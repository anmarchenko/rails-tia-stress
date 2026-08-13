# frozen_string_literal: true

module WorkloadPaths
  class Path1879
    INDEX = 1879
    MODEL_OFFSETS = [193, 145, 78, 89, 110, 148, 153, 81, 34, 107, 147, 39].freeze
    SALT = 40766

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
