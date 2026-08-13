# frozen_string_literal: true

module WorkloadPaths
  class Path3363
    INDEX = 3363
    MODEL_OFFSETS = [66, 162, 126, 130, 57, 6, 153, 20].freeze
    SALT = 98789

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
