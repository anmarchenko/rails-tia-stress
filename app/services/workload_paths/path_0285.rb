# frozen_string_literal: true

module WorkloadPaths
  class Path0285
    INDEX = 285
    MODEL_OFFSETS = [84, 5, 48, 141, 25, 32, 71, 193, 139, 177].freeze
    SALT = 23208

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
