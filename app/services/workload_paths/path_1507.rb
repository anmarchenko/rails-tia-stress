# frozen_string_literal: true

module WorkloadPaths
  class Path1507
    INDEX = 1507
    MODEL_OFFSETS = [57, 186, 106, 99, 18, 101, 199].freeze
    SALT = 21119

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
