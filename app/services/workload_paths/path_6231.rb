# frozen_string_literal: true

module WorkloadPaths
  class Path6231
    INDEX = 6231
    MODEL_OFFSETS = [9, 188, 80, 179, 15, 30, 8, 141, 155, 143, 114, 44].freeze
    SALT = 33484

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
