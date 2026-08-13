# frozen_string_literal: true

module WorkloadPaths
  class Path2899
    INDEX = 2899
    MODEL_OFFSETS = [98, 114, 65, 154, 129, 156, 99, 75].freeze
    SALT = 91069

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
