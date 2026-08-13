# frozen_string_literal: true

module WorkloadPaths
  class Path5403
    INDEX = 5403
    MODEL_OFFSETS = [176, 2, 139, 142, 157, 119].freeze
    SALT = 73695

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
