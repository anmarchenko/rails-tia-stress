# frozen_string_literal: true

module WorkloadPaths
  class Path4161
    INDEX = 4161
    MODEL_OFFSETS = [114, 107, 65, 137, 162, 160, 156, 199, 153, 84].freeze
    SALT = 43997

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
