# frozen_string_literal: true

module WorkloadPaths
  class Path0897
    INDEX = 897
    MODEL_OFFSETS = [191, 138, 139, 178, 188, 25, 96, 142].freeze
    SALT = 44503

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
