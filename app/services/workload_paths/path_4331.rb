# frozen_string_literal: true

module WorkloadPaths
  class Path4331
    INDEX = 4331
    MODEL_OFFSETS = [154, 119, 193, 130, 46, 178, 160, 6, 182].freeze
    SALT = 29834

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
