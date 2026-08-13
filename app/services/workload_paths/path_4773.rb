# frozen_string_literal: true

module WorkloadPaths
  class Path4773
    INDEX = 4773
    MODEL_OFFSETS = [108, 129, 170, 2, 112, 165, 172].freeze
    SALT = 93208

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
