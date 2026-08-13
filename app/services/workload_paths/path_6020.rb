# frozen_string_literal: true

module WorkloadPaths
  class Path6020
    INDEX = 6020
    MODEL_OFFSETS = [135, 191, 183, 173, 181, 0, 106, 185, 20, 73, 19].freeze
    SALT = 67048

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
