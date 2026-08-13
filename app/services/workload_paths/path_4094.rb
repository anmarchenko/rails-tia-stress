# frozen_string_literal: true

module WorkloadPaths
  class Path4094
    INDEX = 4094
    MODEL_OFFSETS = [93, 101, 128, 51, 83, 130, 28, 139, 180, 118].freeze
    SALT = 28016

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
