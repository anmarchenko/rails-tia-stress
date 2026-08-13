# frozen_string_literal: true

module WorkloadPaths
  class Path6525
    INDEX = 6525
    MODEL_OFFSETS = [169, 124, 22, 196, 165, 15, 65, 177, 17, 152, 146, 68].freeze
    SALT = 31770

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
