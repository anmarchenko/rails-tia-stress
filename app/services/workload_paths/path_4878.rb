# frozen_string_literal: true

module WorkloadPaths
  class Path4878
    INDEX = 4878
    MODEL_OFFSETS = [107, 32, 123, 77, 138, 130, 108].freeze
    SALT = 48611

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
