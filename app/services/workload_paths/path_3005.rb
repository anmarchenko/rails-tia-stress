# frozen_string_literal: true

module WorkloadPaths
  class Path3005
    INDEX = 3005
    MODEL_OFFSETS = [59, 40, 4, 162, 192, 100, 43].freeze
    SALT = 36872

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
