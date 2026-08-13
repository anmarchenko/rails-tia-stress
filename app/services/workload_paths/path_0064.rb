# frozen_string_literal: true

module WorkloadPaths
  class Path0064
    INDEX = 64
    MODEL_OFFSETS = [126, 199, 63, 81, 60, 52, 76, 152, 87, 131, 124].freeze
    SALT = 77383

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
