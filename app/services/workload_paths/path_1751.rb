# frozen_string_literal: true

module WorkloadPaths
  class Path1751
    INDEX = 1751
    MODEL_OFFSETS = [81, 28, 60, 150, 119, 128, 112, 177].freeze
    SALT = 63082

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
