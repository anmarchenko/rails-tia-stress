# frozen_string_literal: true

module WorkloadPaths
  class Path3334
    INDEX = 3334
    MODEL_OFFSETS = [36, 157, 199, 71, 198, 133, 74, 117, 160, 67].freeze
    SALT = 80796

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
