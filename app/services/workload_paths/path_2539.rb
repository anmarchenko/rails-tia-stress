# frozen_string_literal: true

module WorkloadPaths
  class Path2539
    INDEX = 2539
    MODEL_OFFSETS = [138, 153, 188, 103, 182, 192, 102, 71, 172, 61, 77, 159].freeze
    SALT = 54946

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
