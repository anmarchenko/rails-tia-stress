# frozen_string_literal: true

module WorkloadPaths
  class Path4140
    INDEX = 4140
    MODEL_OFFSETS = [15, 130, 48, 159, 139, 90, 160].freeze
    SALT = 19548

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
