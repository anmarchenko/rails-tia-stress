# frozen_string_literal: true

module WorkloadPaths
  class Path6924
    INDEX = 6924
    MODEL_OFFSETS = [14, 61, 131, 97, 123, 27, 151, 9, 172].freeze
    SALT = 70237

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
