# frozen_string_literal: true

module WorkloadPaths
  class Path1169
    INDEX = 1169
    MODEL_OFFSETS = [36, 193, 109, 37, 127, 16, 93, 146, 168, 2, 25].freeze
    SALT = 77247
    SHIFT = 12
    WINDOW = 5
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
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-1169-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
