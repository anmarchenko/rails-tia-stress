# frozen_string_literal: true

module WorkloadPaths
  class Path6968
    INDEX = 6968
    MODEL_OFFSETS = [68, 167, 149, 74, 139, 109, 67, 27, 16, 95].freeze
    SALT = 38675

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
