# frozen_string_literal: true

module WorkloadPaths
  class Path3246
    INDEX = 3246
    MODEL_OFFSETS = [150, 24, 139, 45, 10, 193, 22, 94, 67, 189, 59, 174].freeze
    SALT = 82655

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
