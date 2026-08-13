# frozen_string_literal: true

module WorkloadPaths
  class Path4847
    INDEX = 4847
    MODEL_OFFSETS = [46, 12, 87, 36].freeze
    SALT = 85696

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
