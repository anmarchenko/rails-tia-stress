# frozen_string_literal: true

module WorkloadPaths
  class Path3381
    INDEX = 3381
    MODEL_OFFSETS = [67, 11, 177, 180, 136, 26, 107, 127, 59, 70, 36, 43].freeze
    SALT = 29991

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
