# frozen_string_literal: true

module WorkloadPaths
  class Path5824
    INDEX = 5824
    MODEL_OFFSETS = [194, 167, 21, 23, 20, 179, 123, 39, 111, 146, 44, 198].freeze
    SALT = 25891
    SHIFT = 2
    WINDOW = 4
    CHUNK = 6
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5824-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
