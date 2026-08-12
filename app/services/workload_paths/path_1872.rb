# frozen_string_literal: true

module WorkloadPaths
  class Path1872
    INDEX = 1872
    MODEL_OFFSETS = [149, 80, 102, 122, 40, 17, 3, 108, 155, 135, 71, 175].freeze
    SALT = 23125
    SHIFT = 19
    WINDOW = 5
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
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-1872-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
