# frozen_string_literal: true

module WorkloadPaths
  class Path5543
    INDEX = 5543
    MODEL_OFFSETS = [146, 153, 185, 142, 106, 172].freeze
    SALT = 49992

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
