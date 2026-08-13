# frozen_string_literal: true

module WorkloadPaths
  class Path6930
    INDEX = 6930
    MODEL_OFFSETS = [169, 138, 82, 68, 93, 79, 64, 20, 23, 129].freeze
    SALT = 69419

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
