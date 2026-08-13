# frozen_string_literal: true

module WorkloadPaths
  class Path6240
    INDEX = 6240
    MODEL_OFFSETS = [178, 98, 33, 84, 0, 161, 90, 179, 78, 39].freeze
    SALT = 95530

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
