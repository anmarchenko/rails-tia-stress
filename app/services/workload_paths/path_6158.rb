# frozen_string_literal: true

module WorkloadPaths
  class Path6158
    INDEX = 6158
    MODEL_OFFSETS = [157, 102, 4, 139, 142, 66, 62, 59].freeze
    SALT = 35541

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
