# frozen_string_literal: true

module WorkloadPaths
  class Path4026
    INDEX = 4026
    MODEL_OFFSETS = [105, 173, 118, 130, 93, 134, 60, 20, 25].freeze
    SALT = 67902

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
