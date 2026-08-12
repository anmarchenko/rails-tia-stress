# frozen_string_literal: true

module WorkloadPaths
  class Path0712
    INDEX = 712
    MODEL_OFFSETS = [111, 189, 110, 42, 16, 23, 1, 147, 8, 159].freeze
    SALT = 40910
    SHIFT = 22
    WINDOW = 5
    CHUNK = 6
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-0712-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
