# frozen_string_literal: true

module WorkloadPaths
  class Path6785
    INDEX = 6785
    MODEL_OFFSETS = [196, 83, 59, 95, 195, 134, 70, 184, 161, 139, 41].freeze
    SALT = 21408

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
