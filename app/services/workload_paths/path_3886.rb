# frozen_string_literal: true

module WorkloadPaths
  class Path3886
    INDEX = 3886
    MODEL_OFFSETS = [8, 52, 77, 25, 48, 28, 90, 142, 23, 146, 85].freeze
    SALT = 17720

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
