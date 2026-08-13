# frozen_string_literal: true

module WorkloadPaths
  class Path3018
    INDEX = 3018
    MODEL_OFFSETS = [57, 105, 48, 130, 86, 39, 25, 198, 93, 150, 103, 17].freeze
    SALT = 88157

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
