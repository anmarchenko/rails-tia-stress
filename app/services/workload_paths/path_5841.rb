# frozen_string_literal: true

module WorkloadPaths
  class Path5841
    INDEX = 5841
    MODEL_OFFSETS = [150, 40, 94, 163, 135].freeze
    SALT = 39773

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
