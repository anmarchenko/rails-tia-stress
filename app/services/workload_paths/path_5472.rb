# frozen_string_literal: true

module WorkloadPaths
  class Path5472
    INDEX = 5472
    MODEL_OFFSETS = [129, 174, 17, 127, 54, 35, 34, 94, 169, 186, 71, 111].freeze
    SALT = 99266
    SHIFT = 4
    WINDOW = 4
    CHUNK = 2
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5472-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
