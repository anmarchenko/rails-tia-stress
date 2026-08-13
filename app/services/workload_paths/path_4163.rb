# frozen_string_literal: true

module WorkloadPaths
  class Path4163
    INDEX = 4163
    MODEL_OFFSETS = [17, 112, 107, 114, 162].freeze
    SALT = 85423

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
