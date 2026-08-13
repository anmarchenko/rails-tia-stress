# frozen_string_literal: true

module WorkloadPaths
  class Path2308
    INDEX = 2308
    MODEL_OFFSETS = [99, 21, 107, 80].freeze
    SALT = 82098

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
