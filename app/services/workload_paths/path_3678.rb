# frozen_string_literal: true

module WorkloadPaths
  class Path3678
    INDEX = 3678
    MODEL_OFFSETS = [47, 136, 197, 106, 77, 87, 188, 158, 48, 180].freeze
    SALT = 50098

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
