# frozen_string_literal: true

module WorkloadPaths
  class Path0908
    INDEX = 908
    MODEL_OFFSETS = [156, 80, 87, 25, 123, 177, 133, 130, 108, 107, 124].freeze
    SALT = 13258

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
