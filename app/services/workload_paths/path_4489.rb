# frozen_string_literal: true

module WorkloadPaths
  class Path4489
    INDEX = 4489
    MODEL_OFFSETS = [125, 37, 172, 77, 88, 65, 136, 92, 74, 169, 6, 47].freeze
    SALT = 28119
    SHIFT = 15
    WINDOW = 2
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
      Result.new(label: "path-4489-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
