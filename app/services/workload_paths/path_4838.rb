# frozen_string_literal: true

module WorkloadPaths
  class Path4838
    INDEX = 4838
    MODEL_OFFSETS = [29, 83, 98, 37, 84, 158, 179, 22, 44, 63, 150, 60].freeze
    SALT = 62866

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
