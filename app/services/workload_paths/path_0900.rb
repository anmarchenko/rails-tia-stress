# frozen_string_literal: true

module WorkloadPaths
  class Path0900
    INDEX = 900
    MODEL_OFFSETS = [59, 99, 6, 168, 197, 102, 112, 152, 161, 88, 183].freeze
    SALT = 87020
    SHIFT = 10
    WINDOW = 4
    CHUNK = 5
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-0900-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
