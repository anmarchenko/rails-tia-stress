# frozen_string_literal: true

module WorkloadPaths
  class Path2788
    INDEX = 2788
    MODEL_OFFSETS = [93, 187, 182, 138, 176, 58, 156, 139, 17, 54, 158, 5].freeze
    SALT = 11947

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
