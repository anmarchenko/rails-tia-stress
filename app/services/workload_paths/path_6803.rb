# frozen_string_literal: true

module WorkloadPaths
  class Path6803
    INDEX = 6803
    MODEL_OFFSETS = [11, 65, 180, 160, 93, 52, 2, 168, 162, 95, 167].freeze
    SALT = 76474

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
