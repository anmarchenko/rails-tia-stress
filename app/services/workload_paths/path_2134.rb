# frozen_string_literal: true

module WorkloadPaths
  class Path2134
    INDEX = 2134
    MODEL_OFFSETS = [138, 179, 118, 94, 133, 4, 102, 181, 76, 117, 15].freeze
    SALT = 23005
    SHIFT = 13
    WINDOW = 2
    CHUNK = 4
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
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2134-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
