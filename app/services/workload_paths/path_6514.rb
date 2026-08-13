# frozen_string_literal: true

module WorkloadPaths
  class Path6514
    INDEX = 6514
    MODEL_OFFSETS = [32, 86, 24, 35, 155, 167, 66, 113, 57, 43, 20].freeze
    SALT = 17065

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
