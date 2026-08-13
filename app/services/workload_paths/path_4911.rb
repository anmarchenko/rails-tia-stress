# frozen_string_literal: true

module WorkloadPaths
  class Path4911
    INDEX = 4911
    MODEL_OFFSETS = [111, 35, 119, 184, 89, 110, 12, 164, 39, 36, 73, 123].freeze
    SALT = 23761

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
